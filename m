From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nodejs default version / outdated nodejs
Date: Thu, 18 Feb 2016 18:58:12 +0000
Message-ID: <13103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13103
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently the default nodejs version is `nodejs-4.2.3` which is pretty ancient. There is `nodejs-5_x` which is currently at `nodejs-5.4.1` which is also not recent anymore. 

I wonder if there is any reason not to default nodejs to version 5.x and just keep `nodejs-4_x` and `nodejs-0_10` alongside ?

What would the requirements/implications for this be ? I suppose all `nodePackages.xxx` packages would have to be updated ? Is that a problem ? Are there any other reasons not to do this ?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13103
