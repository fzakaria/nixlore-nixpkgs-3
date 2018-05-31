From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lz4: 131 -> 1.8.2
Date: Thu, 31 May 2018 01:38:00 +0000
Message-ID: <41293.c393373865@nixpkgs.nixlore.dev>
In-Reply-To: <41293@nixpkgs.nixlore.dev>
References: <41293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41293#issuecomment-393373865
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is very likely to break some packages (in particular due to the changes in API). I think it should be approached like boost in https://github.com/NixOS/nixpkgs/pull/41258#issuecomment-393216626: wait for the current staging to complete and be merged to master, then merge this PR to staging. (A better workflow is under discussion at https://github.com/NixOS/rfcs/pull/26#issuecomment-392891246.)
