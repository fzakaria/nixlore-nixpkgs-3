From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libcap_progs: fix bash path
Date: Tue, 03 Feb 2015 11:59:42 +0000
Message-ID: <6109.c72638810@nixpkgs.nixlore.dev>
In-Reply-To: <6109@nixpkgs.nixlore.dev>
References: <6109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6109#issuecomment-72638810
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti sorry thought you wanted to use $SHELL at runtime not during substitution at compile time. I agree that it could have been a runtime dep, not sure what were the exact implications. In particular, maybe capsh needs bash with readline support.
