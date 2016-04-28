From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc-5.3.0-lib contains 32 bit libs in lib64 and breaks buildFHSUserEnv/buildFHSChrootEnv
Date: Thu, 28 Apr 2016 16:35:57 +0000
Message-ID: <15033.c215487885@nixpkgs.nixlore.dev>
In-Reply-To: <15033@nixpkgs.nixlore.dev>
References: <15033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15033#issuecomment-215487885
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was worked around by https://github.com/NixOS/nixpkgs/commit/bf5e339d246714b59ee6ac14d9a76eb39ff1241b.
