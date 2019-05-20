From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mongodb: Add authentication support
Date: Mon, 20 May 2019 22:00:44 +0000
Message-ID: <36421.c494166421@nixpkgs.nixlore.dev>
In-Reply-To: <36421@nixpkgs.nixlore.dev>
References: <36421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36421#issuecomment-494166421
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't the option `initalPassword` would be enough? We could test against it being != null instaed of havin the `enableAuth` option.
