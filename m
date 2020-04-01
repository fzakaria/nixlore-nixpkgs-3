From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-compute-engine-oslogin: 1.5.3 -> 20200325.00
Date: Wed, 01 Apr 2020 12:24:22 +0000
Message-ID: <83969.c607218030@nixpkgs.nixlore.dev>
In-Reply-To: <83969@nixpkgs.nixlore.dev>
References: <83969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83969#issuecomment-607218030
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, seems there's now also a lookup happening for the `nscd`, and our mock metadata server doesn't (yet) have a handler for it.
