From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] add MacVim
Date: Sat, 07 Jun 2014 06:12:47 +0000
Message-ID: <2856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2856
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds [`MacVim`](https://github.com/b4winckler/macvim) for Darwin, with all the bells and whistles enabled.

I've manually tested that this works from both the terminal and the Cocoa gui, along with all of the interpreter interfaces.

The included patch removes MacVim's reliance on the system frameworks. I had to, regrettably, use some full paths to `xcodebuild` and `xcode-select`.

Once `cscope` builds on Darwin, I intend to add support for that too.

@jwiegley I see that you use Darwin quite a bit; would you mind taking a look at this and telling me what you think?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2856
base-commit: 393923a8697e7ce7da0cd434a1025102fb9aa47c
