From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecl_16_1_2: Adopt upstream error handling patch
Date: Mon, 23 Apr 2018 19:04:35 +0000
Message-ID: <39380.c383687097@nixpkgs.nixlore.dev>
In-Reply-To: <39380@nixpkgs.nixlore.dev>
References: <39380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39380#issuecomment-383687097
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, EQL still works fine, not sure if it needs threads. Also, ECL works well as a standalone Lisp implementation.

I agree that it is strange to use Maxima with ECL except for Sage. Maybe override `ecl` thread support in `maxima-ecl`?
