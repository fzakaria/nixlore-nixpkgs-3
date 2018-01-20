From: "RocketPuppy" <RocketPuppy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keybase GUI shouldn't check hardcoded /keybase mountpoint
Date: Sat, 20 Jan 2018 18:00:55 +0000
Message-ID: <31261.c359190071@nixpkgs.nixlore.dev>
In-Reply-To: <31261@nixpkgs.nixlore.dev>
References: <31261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31261#issuecomment-359190071
X-GitHub-Login: RocketPuppy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also seeing this issue. Although in my case I've run both the kbfs and keybase services using:
```
systemctl --user start keybase
systemctl --user start kbfs
```
After the kbfs service started I had a `keybase/` directory in my home. Setting the suggested env variable then worked fine.
