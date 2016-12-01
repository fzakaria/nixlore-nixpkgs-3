From: "DavidEGrayson" <DavidEGrayson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Make cross-compiling with the crossSystem argument work
Date: Thu, 01 Dec 2016 18:39:49 +0000
Message-ID: <18386.c264255921@nixpkgs.nixlore.dev>
In-Reply-To: <18386@nixpkgs.nixlore.dev>
References: <18386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18386#issuecomment-264255921
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The status of this pull request is still the same as last time: I am (slowly) working on this [drvdiff utility](https://github.com/DavidEGrayson/drvdiff) so I can efficient debug why my cross toolchain would compile for the wrong ARM architecture when I try to compile "hello" for the Raspberry Pi.  Pull request #19940 has been merged recently, so this pull request will need some work to avoid conflicts when we finally get it working.

I think the right order to do things is to get drvdiff working, figure out why this pull request did not work, fix it, and then work on rebasing the whole thing onto the latest nixpkgs master and resolving conflicts.

I did some more work for this pull request back in September but I had not pushed those commits to the pull request branch because I was intending to clean them up.  Well, to make it easier for other people who want to help out, I have now pushed those commits to the pull request branch (updating that branch from 873da5a to 9cedf1b).
