From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scarab: Add version test
Date: Sat, 08 Mar 2025 15:57:18 +0000
Message-ID: <345209.c2708366973@nixpkgs.nixlore.dev>
In-Reply-To: <345209@nixpkgs.nixlore.dev>
References: <345209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345209#issuecomment-2708366973
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250308155718.3gtTzOoeUKfa4Ymy7yoWWreuu7jtGZT5ikvOj3bevf4@z>

> You can perhaps use the new hook tmpDirAsHomeHook for the test phase ?

Thank you, but the bigger problem is that [`Scarab --version` tries to run GUI code](https://github.com/fifty-six/Scarab/issues/241). I'll just put this on hold until that's fixed upstream.
