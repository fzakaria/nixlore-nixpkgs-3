From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] build GTK icon caches for some packages
Date: Mon, 08 Oct 2018 14:29:13 +0000
Message-ID: <47690.c427857023@nixpkgs.nixlore.dev>
In-Reply-To: <47690@nixpkgs.nixlore.dev>
References: <47690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47690#issuecomment-427857023
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Should we do this? Icon cache is supposed to be global state

@jtojnar I am not sure. But I am getting warnings with `xfce4-appearance-settings` with the icon themes that do not have a cache:

![screenshot_2018-10-08_11-23-55](https://user-images.githubusercontent.com/1217934/46614798-18fb9180-caed-11e8-946f-4ac9d5ea74e2.png)
