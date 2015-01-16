From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: obnam benchmark does not function
Date: Fri, 16 Jan 2015 18:28:50 +0000
Message-ID: <578.c70298635@nixpkgs.nixlore.dev>
In-Reply-To: <578@nixpkgs.nixlore.dev>
References: <578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578#issuecomment-70298635
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this issue can be closed, since obnam version 1.7 the `obnam-benchmark` tool is no longer installed. From `obnam-1.8/NEWS`:

> The `obnam-benchmark` program got rewritten so that it'll do something useful, but at the same time, it is no longer useful as a general tool. It is now expected to be run from the Obnam source tree (a cloned git repository), and isn't installed anymore.
