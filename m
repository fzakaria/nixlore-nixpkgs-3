From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-chrome fails to find libpangocairo
Date: Wed, 20 Apr 2016 08:55:41 +0000
Message-ID: <14695.c212336916@nixpkgs.nixlore.dev>
In-Reply-To: <14695@nixpkgs.nixlore.dev>
References: <14695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14695#issuecomment-212336916
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`buildEnv` has many more use cases than this broken one, but I agree - we should check those. Could you create another ticket and tag it with the `closure-size` tag (like this one)?
