From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon session crash after lock or suspend with multi-monitors
Date: Tue, 23 Apr 2019 10:38:24 +0000
Message-ID: <60082.c485750104@nixpkgs.nixlore.dev>
In-Reply-To: <60082@nixpkgs.nixlore.dev>
References: <60082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60082#issuecomment-485750104
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Steps 3-5 look exactly how a crash in a session would look like, also assuming you're using the default gtk LightDM greeter.

But these logs look like X died took everything with it. 
Can you get a stack trace from coredumpctl or maybe something from the Xorg logs?
