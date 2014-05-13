From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: faillog looks for /etc/faillog
Date: Tue, 13 May 2014 10:52:42 +0000
Message-ID: <2575.c42941080@nixpkgs.nixlore.dev>
In-Reply-To: <2575@nixpkgs.nixlore.dev>
References: <2575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2575#issuecomment-42941080
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat no because pam_tally is not used, thus fails are not logged at all. I will make a PR for that.
