From: "xpe" <xpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssh: Consider using Apple's source release on darwin
Date: Wed, 16 Jun 2021 19:26:32 +0000
Message-ID: <62353.c862653000@nixpkgs.nixlore.dev>
In-Reply-To: <62353@nixpkgs.nixlore.dev>
References: <62353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62353#issuecomment-862653000
X-GitHub-Login: xpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@uri-canva The primary point of this GitHub issue is to suggest that Nix use the Apple-patched OpenSSH so that macOS Keychain integration works.

Adding the `IgnoreUnknown` line does not *fix* the core problem (lack of Keychain integration), not even temporarily. So, since I can be pedantic, I wouldn't call it a *workaround* (which I define as a 'temporary fix' -- often requiring a person to hold their nose).
