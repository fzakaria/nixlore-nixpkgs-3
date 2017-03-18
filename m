From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] LLVM 3.9 improvements
Date: Sat, 18 Mar 2017 19:15:36 +0000
Message-ID: <24018.c287568113@nixpkgs.nixlore.dev>
In-Reply-To: <24018@nixpkgs.nixlore.dev>
References: <24018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24018#issuecomment-287568113
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be appropriate/neater to use `moveToOutput` here? Creates directories and is benign when pattern doesn't exist, so might be a bit neater.  Haven't used it much myself though so whatever you think is best :).
