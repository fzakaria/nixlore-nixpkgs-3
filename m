From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hobbits: init at 0.52.0
Date: Fri, 27 Nov 2020 23:54:47 +0000
Message-ID: <84856.c735013455@nixpkgs.nixlore.dev>
In-Reply-To: <84856@nixpkgs.nixlore.dev>
References: <84856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84856#issuecomment-735013455
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not build:

```
peakselector.cpp: In member function 'virtual void PeakSelector::paintEvent(QPaintEvent*)':
peakselector.cpp:69:18: error: aggregate 'QPainterPath path' has incomplete type and cannot be defined
   69 |     QPainterPath path;
      |                  ^~~~

```
