From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freetype: 2.6.2 -> 2.6.5
Date: Sat, 20 Aug 2016 00:01:08 +0000
Message-ID: <17770.c241163234@nixpkgs.nixlore.dev>
In-Reply-To: <17770@nixpkgs.nixlore.dev>
References: <17770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17770#issuecomment-241163234
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've readded new Infinality patches at fd7659261c62efe89d1f75db6520c30e4ce35766. Combined testing with AbiWord and mousepad on a virtual machine showed no problems. I want this to get into the next Hydra building round to ease the load on it (it's _quite_ loaded, with new glibc and stuff). I'll merge those; if there's any problem found we can revert and still get less load (the next round will rebuild the world anyway).
