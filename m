From: "eskimor" <eskimor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Provide users.setupHomeScript option
Date: Mon, 24 Aug 2015 11:13:31 +0000
Message-ID: <9073.c134155488@nixpkgs.nixlore.dev>
In-Reply-To: <9073@nixpkgs.nixlore.dev>
References: <9073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9073#issuecomment-134155488
X-GitHub-Login: eskimor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij So basically a system where dot files are overridden by system ones, only if they don't exist or if they haven't changed from previously provided ones? What are the benefits to just managing your dot files in a git repo?

If I understand your system correctly, a typical workflow would look like this:
1. Hack around - ok it works
2. Put it in "official repo"
3. Revert local changes
4. Have system install updated ones?

In contrast, git workflow:
1. Hack around - ok it works
2. Check in & push - done

Best regards,

Robert
