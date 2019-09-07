From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rss2email: 3.9 -> 3.10
Date: Sat, 07 Sep 2019 05:27:48 +0000
Message-ID: <67889.c529074956@nixpkgs.nixlore.dev>
In-Reply-To: <67889@nixpkgs.nixlore.dev>
References: <67889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67889#issuecomment-529074956
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch Being currently with no time to fix it, I'd say we can merge and see later. Intuitively it's due to the opensmtpd version upgrade which introduced another config file format, and should be pretty quick to fix, but I just don't have time right now.

And as the 19.09 cutoff is quite soon… maybe let's just merge by then? :)
