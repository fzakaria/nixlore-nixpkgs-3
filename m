From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vagrant: broken due incorrect bundler version
Date: Tue, 20 Mar 2018 08:01:27 +0000
Message-ID: <36880.c374507747@nixpkgs.nixlore.dev>
In-Reply-To: <36880@nixpkgs.nixlore.dev>
References: <36880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36880#issuecomment-374507747
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aneeshusa it is coming from ruby 2.4. rubygems has bundler and this is where vagrant picks it up.
