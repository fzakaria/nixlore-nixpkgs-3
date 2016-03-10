From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problem attempting to mkMultiInstance
Date: Thu, 10 Mar 2016 09:54:34 +0000
Message-ID: <6784.c194762744@nixpkgs.nixlore.dev>
In-Reply-To: <6784@nixpkgs.nixlore.dev>
References: <6784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6784#issuecomment-194762744
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe this should be done the other way around. `nginx` would act as a template and if you want multiple instances of it you call `mkInstance name: template:`.
