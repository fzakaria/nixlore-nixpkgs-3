From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Oracle Java Mission Control: fix startup
Date: Sat, 23 Apr 2016 23:49:26 +0000
Message-ID: <14924.c213853827@nixpkgs.nixlore.dev>
In-Reply-To: <14924@nixpkgs.nixlore.dev>
References: <14924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14924#issuecomment-213853827
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lib/ant-javafx.jar` also have `com/oracle/tools/packager/linux/libpackager.so`. Should we also patchelf this?
