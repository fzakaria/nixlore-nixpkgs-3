From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: service dhparams-init fails
Date: Tue, 07 Mar 2017 13:09:19 +0000
Message-ID: <23508.c284716679@nixpkgs.nixlore.dev>
In-Reply-To: <23508@nixpkgs.nixlore.dev>
References: <23508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23508#issuecomment-284716679
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would go with just removing it. Anyway I don't think the service should be running if the option is not being used.
