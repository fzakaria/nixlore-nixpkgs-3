From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsettings-qt: init at 0.1.20170824
Date: Wed, 07 Mar 2018 12:48:08 +0000
Message-ID: <36320.c371127818@nixpkgs.nixlore.dev>
In-Reply-To: <36320@nixpkgs.nixlore.dev>
References: <36320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36320#issuecomment-371127818
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>But there is an issue yet: if the dependency `qt5.full` is removed, building fails

I have replaced the dependency on `qt5.full` to a dependency on `(qt5.env "my-${qtdeclarative.name}" ([qtdeclarative]))`.
