From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: patch CVE-2016-0728 [security, local privilege escalation]
Date: Wed, 20 Jan 2016 12:48:55 +0000
Message-ID: <12492.c173194797@nixpkgs.nixlore.dev>
In-Reply-To: <12492@nixpkgs.nixlore.dev>
References: <12492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12492#issuecomment-173194797
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not a big deal, but in future I'd suggest using `fetchPatch` or otherwise keeping the patch remote. I don't think it's sustainable to keep putting external content into nixpkgs proper.
