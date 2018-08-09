From: "imalsogreg" <imalsogreg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-okta: init at 0.19.0
Date: Thu, 09 Aug 2018 15:43:46 +0000
Message-ID: <44819.c411803328@nixpkgs.nixlore.dev>
In-Reply-To: <44819@nixpkgs.nixlore.dev>
References: <44819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44819#issuecomment-411803328
X-GitHub-Login: imalsogreg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One issue with this PR - the size of the `vendor` directory in the github checkout is 8Mb. It might be better to use a fork of the `aws-okta` repository that doesn't include `vendor`, and to use `goDeps` to manage the dependencies?
