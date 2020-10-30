From: "MichielDerhaeg" <MichielDerhaeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpa_supplicant service fails when going out of sleep
Date: Fri, 30 Oct 2020 18:46:56 +0000
Message-ID: <79514.c719732861@nixpkgs.nixlore.dev>
In-Reply-To: <79514@nixpkgs.nixlore.dev>
References: <79514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79514#issuecomment-719732861
X-GitHub-Login: MichielDerhaeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar Tried without `interfaces`. Nothing has changed.

This problem is probably partially caused by the particular hardware I'm using (broadcom).
The service scripts can't deal with the interface taking a while to come back up.

Before `wpa_supplicant` just ran without interfaces specified (I think), and then it took care of that for us.
