From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nicotineplus: init at 1.4.1
Date: Mon, 14 Jan 2019 01:02:08 +0000
Message-ID: <53861.c453882211@nixpkgs.nixlore.dev>
In-Reply-To: <53861@nixpkgs.nixlore.dev>
References: <53861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53861#issuecomment-453882211
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds locally and executes, though there is this warning
```
Nicotine+ supports a country code blocker. This requires a (GPL'ed)
          library called GeoIP. You can find it here: C library:
          http://www.maxmind.com/app/c Python bindings:
          http://www.maxmind.com/app/python (the python bindings require the C
          library)
```

Please squash your commits into one with a message identical to your pr title aside from the changed attribute `nicotine-plus`.
