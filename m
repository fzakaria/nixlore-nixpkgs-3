From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Generalize dockerTools to other container platforms
Date: Tue, 08 Nov 2016 00:06:24 +0000
Message-ID: <20238.c259004454@nixpkgs.nixlore.dev>
In-Reply-To: <20238@nixpkgs.nixlore.dev>
References: <20238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20238#issuecomment-259004454
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure agreed. But for the design I wouldn't suggest a common front API. I'm pretty sure it will be more headaches than anything. Rather have dockerTools, rktTools that use some common shared nix code.
