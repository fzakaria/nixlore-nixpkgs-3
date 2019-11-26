From: "marcus7070" <marcus7070@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slic3r: patch to fix compile error if Boost > 1.55
Date: Tue, 26 Nov 2019 09:57:35 +0000
Message-ID: <74251.c558553858@nixpkgs.nixlore.dev>
In-Reply-To: <74251@nixpkgs.nixlore.dev>
References: <74251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74251#issuecomment-558553858
X-GitHub-Login: marcus7070
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For bonus marks, I think I should:

- [x] Figure out what versions of Boost require this patch
- [x] Add a conditional and only apply the patch if needed
- [x] Test with different versions of Boost

I'm also open to advice on if a patch is the appropriate way to fix this, or should I be taking a later commit from the Slic3r repo where they have fixed it (but note there is no proper release with the fix included).
