From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperopt: init at 0.2.2
Date: Fri, 28 Feb 2020 18:24:15 +0000
Message-ID: <74783.c592661521@nixpkgs.nixlore.dev>
In-Reply-To: <74783@nixpkgs.nixlore.dev>
References: <74783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74783#issuecomment-592661521
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's just to refactor out the logic, the important part is passing it to setup() https://github.com/hyperopt/hyperopt/blob/b593d18ada68abe96e84b43055dec0cc799a5891/setup.py#L146

either way, both parts are necessary, and the data should be getting exported if it's able to correctly find the data
