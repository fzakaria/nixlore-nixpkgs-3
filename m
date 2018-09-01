From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez: 5.49 -> 5.50
Date: Sat, 01 Sep 2018 11:00:38 +0000
Message-ID: <41583.c417850938@nixpkgs.nixlore.dev>
In-Reply-To: <41583@nixpkgs.nixlore.dev>
References: <41583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41583#issuecomment-417850938
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xeji / @ryantm  : Please merge as well to 18.03  (actually using bluez-5.48). This fixes Bluetooth device not working after suspend regression:

 -  [Bug 1534857 – bluez regression: Bluetooth audio fails to reconnect after resume](https://bugzilla.redhat.com/show_bug.cgi?id=1534857)

     > I confirm that downgrading to bluez-5.47-2.fc27.x86_64 from bluez-5.48-1.fc27.x86_64 solved (temporarily) the issue.

     > So far looks like bluez-5.48-2.fc27 fixes this on T470.
