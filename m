From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Home-assistant package integration test failure
Date: Tue, 31 Mar 2020 22:04:20 +0000
Message-ID: <82441.c606901445@nixpkgs.nixlore.dev>
In-Reply-To: <82441@nixpkgs.nixlore.dev>
References: <82441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82441#issuecomment-606901445
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so probably it hasn't got anything to do with the ordering of the keys. I've tried it in docker just now (I don't know why I didn't think about that earlier...), but in both cases I get 'Unauthorized' responses. I've made a bug report against home-assistant to request more information, because I'm not sure why it's not working as expected. Issue is linked in.
