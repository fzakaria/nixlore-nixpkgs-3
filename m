From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acme service: generate a CA for self-signed certificate
Date: Wed, 11 Apr 2018 15:35:43 +0000
Message-ID: <38372.c380496853@nixpkgs.nixlore.dev>
In-Reply-To: <38372@nixpkgs.nixlore.dev>
References: <38372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38372#issuecomment-380496853
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wmertens The point is to make _some_ test certificates so that nginx can start (it fails otherwise without a cert at all) and `simp_le` can then replace them with proper certs.
