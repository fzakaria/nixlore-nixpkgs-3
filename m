From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snippetpixie: 1.3.1 -> 1.3.2
Date: Thu, 21 May 2020 08:24:09 +0000
Message-ID: <88228.r415965664@nixpkgs.nixlore.dev>
In-Reply-To: <88228@nixpkgs.nixlore.dev>
References: <88228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88228#pullrequestreview-415965664
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds, but did not test functionality due to being on sway. Application seems to require X11.
```
(com.github.bytepixie.snippetpixie:29587): dbind-WARNING **: 04:23:08.667: AT-SPI: Error retrieving accessibility bus address: org.freedesktop.DBus.Error.ServiceUnknown: The name org.a11y.Bus was not provided by any .service files

(com.github.bytepixie.snippetpixie:29587): Wnck-WARNING **: 04:23:08.667: libwnck is designed to work in X11 only, no valid display found
```
