From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox and Chromium "set as default" not including wrapper
Date: Mon, 24 Nov 2014 11:05:39 +0000
Message-ID: <4370.c64178631@nixpkgs.nixlore.dev>
In-Reply-To: <4370@nixpkgs.nixlore.dev>
References: <4370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4370#issuecomment-64178631
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is handled and detected with mimetypes.

```
xdg-mime default google-chrome.desktop text/html
xdg-mime default google-chrome.desktop x-scheme-handler/http
xdg-mime default google-chrome.desktop x-scheme-handler/https
xdg-mime default google-chrome.desktop x-scheme-handler/about

```
