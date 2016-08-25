From: "palinek" <palinek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patch Qt 5.4.1 to use XDG_CONFIG_DIRS in QSettings
Date: Thu, 25 Aug 2016 16:05:26 +0000
Message-ID: <7525.c242443615@nixpkgs.nixlore.dev>
In-Reply-To: <7525@nixpkgs.nixlore.dev>
References: <7525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7525#issuecomment-242443615
X-GitHub-Login: palinek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sure, I'm just thinking that the Qt developers will be skeptical if the patch breaks backward compatibility or results in different behavior between Windows and Linux...

You may be right, but let's the Qt guys judge it (to take further actions only in case they are realy required by Qt), submitted -> https://codereview.qt-project.org/#/c/169245/
