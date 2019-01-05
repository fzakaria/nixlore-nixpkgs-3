From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] ktouch: init at 18.12.0
Date: Sat, 05 Jan 2019 01:29:50 +0000
Message-ID: <53256.c451615868@nixpkgs.nixlore.dev>
In-Reply-To: <53256@nixpkgs.nixlore.dev>
References: <53256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53256#issuecomment-451615868
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg You're right, once installed into a profile it runs fine. Damn Qt impurities.
Do you know whether this is one of the Qt plugin impurities that might get fixed with #44047 or does QML introduce its own quirks?
