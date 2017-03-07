From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: service dhparams-init fails
Date: Tue, 07 Mar 2017 09:48:01 +0000
Message-ID: <23508.c284672674@nixpkgs.nixlore.dev>
In-Reply-To: <23508@nixpkgs.nixlore.dev>
References: <23508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23508#issuecomment-284672674
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The service should be disabled unless `security.dhparams` is non-empty imho. I don't understand the part 
```
rmdir -p --ignore-fail-on-non-empty ${cfg.path}
```
