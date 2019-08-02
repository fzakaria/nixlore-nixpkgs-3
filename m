From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: 2.79b -> 2.80
Date: Fri, 02 Aug 2019 13:13:38 +0000
Message-ID: <65606.c517695772@nixpkgs.nixlore.dev>
In-Reply-To: <65606@nixpkgs.nixlore.dev>
References: <65606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65606#issuecomment-517695772
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verified the hash since I can actually download the source now. Added back the wrapper since `blender --python-expr 'import numpy'` doesn't work without it.
