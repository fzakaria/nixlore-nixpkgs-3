From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] file-rename: removed redundant packaging
Date: Fri, 12 Apr 2019 09:47:30 +0000
Message-ID: <57866.c482512259@nixpkgs.nixlore.dev>
In-Reply-To: <57866@nixpkgs.nixlore.dev>
References: <57866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57866#issuecomment-482512259
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The file removed is still referenced elsewhere, resulting in eval failure.
