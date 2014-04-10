From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Systemd Upgrade Patches
Date: Thu, 10 Apr 2014 09:12:50 +0000
Message-ID: <1985.c40057684@nixpkgs.nixlore.dev>
In-Reply-To: <1985@nixpkgs.nixlore.dev>
References: <1985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1985#issuecomment-40057684
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, on second thought I'm not opposed to depending on a newer kernel. IMO I wouldn't say NixOS supports grsecurity until #1187 and #1875 get merged, at least.

In the mean time, as @thoughtpolice says, grsec's stable patch is moving towards a newer kernel, and until that happens, grsec's testing patch is actually perfectly usable and very stable in practice. IMHO at this point in time NixOS needs a newer systemd more badly than to keep grsec-stable compatibility... :)
