From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam: add pam_wheel
Date: Tue, 20 May 2014 14:59:27 +0000
Message-ID: <2670.c43637390@nixpkgs.nixlore.dev>
In-Reply-To: <2670@nixpkgs.nixlore.dev>
References: <2670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2670#issuecomment-43637390
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other distributions fix it by tracking getuid, and not loginuid set by audit. I'm not sure it's the right choice.
