From: "mucaho" <mucaho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: QGIS can't load plugin processing
Date: Wed, 05 Aug 2015 10:37:47 +0000
Message-ID: <9121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9121
X-GitHub-Login: mucaho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

QGis (master, v.2.10.1) can not find the python module `PyQt4.Qsci`, which is a dependency for the plugin processing.
Possibly [related SE post](http://gis.stackexchange.com/q/88261).
Other [possibly relevant google results](https://www.google.com/search?q=qgis+no+module+named+qsci).

[This is an important plugin](http://docs.qgis.org/2.0/en/docs/user_manual/processing/index.html), it's used to call over 300 algorithms (if I'm not mistaken).

cc @viric

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9121
