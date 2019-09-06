From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dolphin "Unable to create io-slave. klauncher said: Unknown protocol 'baloosearch'."
Date: Fri, 06 Sep 2019 05:56:52 +0000
Message-ID: <68174.c528720670@nixpkgs.nixlore.dev>
In-Reply-To: <68174@nixpkgs.nixlore.dev>
References: <68174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68174#issuecomment-528720670
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is also a similar bug with Kmail if you don't include Akonadi in system path.
Something must have changed in the way binaries are found.
