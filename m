From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manual: limit text width
Date: Tue, 08 Jan 2019 09:43:07 +0000
Message-ID: <53634.c452235738@nixpkgs.nixlore.dev>
In-Reply-To: <53634@nixpkgs.nixlore.dev>
References: <53634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53634#issuecomment-452235738
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should it be `width` or `max-width`? Should it be `px` or `em`?

(of course it is sad when we hardcode the layout preferred by some instead of people using the numerous options present in browsers to control the layout, but I think we should at least minimize the harm to people who actually do configure the browser)
