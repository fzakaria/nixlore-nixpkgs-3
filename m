From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd.services.<service>.serviceConfig should support multiple entries per option
Date: Thu, 22 Sep 2016 11:26:42 +0000
Message-ID: <18838.c248876539@nixpkgs.nixlore.dev>
In-Reply-To: <18838@nixpkgs.nixlore.dev>
References: <18838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18838#issuecomment-248876539
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't tried with `DeviceAllow` and `Environment`, but for `ExecStart` it is possible to use a list for multiple lines. (In #17933 `script` is a deliberate choice for the flexibility it brings)
