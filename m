From: "M-Gregoire" <M-Gregoire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Home-assistant setup
Date: Sat, 09 Feb 2019 14:39:37 +0000
Message-ID: <55479.c462049814@nixpkgs.nixlore.dev>
In-Reply-To: <55479@nixpkgs.nixlore.dev>
References: <55479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55479#issuecomment-462049814
X-GitHub-Login: M-Gregoire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for your quick answer.

Do you have any idea of what could explain the timeout when trying to access the frontend on `ip:8123`? I waited more than an hour to be sure everything was correctly setup but always ended up with the same result.

Apart from the systemctl logs, is there anything I could check?

`/var/lib/hass/home-assistant.log` only contains the following
```
2019-02-09 14:59:06 WARNING (MainThread) [homeassistant.bootstrap] Skipping pip installation of required modules. This may cause issues
```
