From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Precision strike
Date: Mon, 12 Jun 2017 09:29:38 +0000
Message-ID: <23560.c307737602@nixpkgs.nixlore.dev>
In-Reply-To: <23560@nixpkgs.nixlore.dev>
References: <23560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23560#issuecomment-307737602
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only code that's almost copied verbatim is the option-getting part, and the code implementing the actual functionality is very different. I don't think it would be very beneficial to make the option-getting code common to the two.
