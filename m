From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Ensure dbus detects new services
Date: Mon, 12 Dec 2016 15:53:02 +0000
Message-ID: <20871.c266466875@nixpkgs.nixlore.dev>
In-Reply-To: <20871@nixpkgs.nixlore.dev>
References: <20871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20871#issuecomment-266466875
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@layus Yes. I did a fresh re-creation of the environment and images. The above is the result of a `nixops create` followed by a `nixops deploy`.
```
nixos-version
17.03.git.9b473fb (Gorilla)
```
```
commit 9b473fb2e67f0ac11c56b6f1c2fab17fca2f4b25
Merge: 09fecd18b2 9ee476c0e3
Author: Thomas Bereknyei <tomberek@gmail.com>
Date:   Mon Dec 12 10:24:45 2016 -0500

    Merge branch 'dbus-reload' of github.com:layus/nixpkgs into dbus_reload

commit 09fecd18b2ebf7d309478b90965110b1f02f4650
Merge: 7c8d4cd9a9 570708183b
Author: Peter Simons <simons@cryp.to>
Date:   Mon Dec 12 14:46:27 2016 +0100

    Merge pull request #21002 from Profpatsch/hoogle-local

    haskellPackages: add hoogleLocal

```
