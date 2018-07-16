From: "silverhook" <silverhook@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Move note from COPYING into new file COPYING-NOTICE
Date: Mon, 16 Jul 2018 12:16:03 +0000
Message-ID: <43575.c405228419@nixpkgs.nixlore.dev>
In-Reply-To: <43575@nixpkgs.nixlore.dev>
References: <43575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43575#issuecomment-405228419
X-GitHub-Login: silverhook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @armijnhemel that SPDX IDs are a great thing. BTW, [REUSE.software](https://reuse.software/) are some good best practices (and scripts) for it. It doesn’t address the distro PoV much yet though – perhaps someone should post distros’ concerns/ideas to its issue tracker (hint hint).

Legally speaking it matters little whether you have the notice in the `README` or `LICENSE` or `COPYING`. I think it’s OK where it is, but it would just as well fit well in either `README` or even `FAQ`. Personally, I would keep license text canonical and add further info in `README`.

Regarding GitHub’s scanner, for any serious compliance work it completely oversimplifies the situation. But as a quick indication of what the (most probable) main outbound license of the project is, it can be quite useful.

Let’s not dive into how much people grasp the nuances between licenses – e.g. here’s a [line-for-line analysis of the MIT license](https://writing.kemitchell.com/2016/09/21/MIT-License-Line-by-Line.html) (only) from the US legal system’s PoV ;)

To sum up, I don’t see a huge need for the change; but if we’re doing it, I would expect the notice (as well as mention of MIT) in the `README` file.
