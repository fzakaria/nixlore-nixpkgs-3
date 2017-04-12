From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Link to libraries through absolute paths?
Date: Wed, 12 Apr 2017 18:49:13 +0000
Message-ID: <24844.c293672586@nixpkgs.nixlore.dev>
In-Reply-To: <24844@nixpkgs.nixlore.dev>
References: <24844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24844#issuecomment-293672586
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But are the sane plugin `.so`:s referenced by `DT_NEEDED` and not `dlopen()`:ed? I don't think why `dlopen()` with `LD_LIBRARY_PATH` wouldn't work anymore.
