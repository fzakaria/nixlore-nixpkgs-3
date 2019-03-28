From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.32
Date: Thu, 28 Mar 2019 08:53:10 +0000
Message-ID: <57027.c477504882@nixpkgs.nixlore.dev>
In-Reply-To: <57027@nixpkgs.nixlore.dev>
References: <57027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57027#issuecomment-477504882
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason adding ApplicationServices didn't fix the doc build for darwin, it's still complaining about not finding it. We can work around it by not generating docs on darwin: #58474, though I'm not sure what considered best practice when dropping outputs.
