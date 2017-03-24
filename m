From: "edanaher" <edanaher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: enableACME without SSL can result in wrong certificate being served
Date: Fri, 24 Mar 2017 12:14:55 +0000
Message-ID: <23711.c289007435@nixpkgs.nixlore.dev>
In-Reply-To: <23711@nixpkgs.nixlore.dev>
References: <23711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23711#issuecomment-289007435
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fadenb - You're right about enableACME and forceSSL being fine for letsencrypt; on a new test, the certificate was issued, it just wasn't being served.  So this ticket is just about confusing configuration options.
