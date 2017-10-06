From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Get rid of most @rpath nonsense on Darwin
Date: Fri, 06 Oct 2017 11:47:32 +0000
Message-ID: <30150.c334732823@nixpkgs.nixlore.dev>
In-Reply-To: <30150@nixpkgs.nixlore.dev>
References: <30150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30150#issuecomment-334732823
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because of the `patchelf --shrink-rpath` stdenv does.
