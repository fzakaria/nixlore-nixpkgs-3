From: "devhell" <devhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mdmonitor service in 19.09 is misconfigured and fails to start
Date: Thu, 19 Dec 2019 14:29:57 +0000
Message-ID: <72394.c567512157@nixpkgs.nixlore.dev>
In-Reply-To: <72394@nixpkgs.nixlore.dev>
References: <72394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72394#issuecomment-567512157
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor You're right and I can see your point, but just letting a service fail without more information is not really user-friendly. Maybe a warning that explicitly points out why the service is failing? Or maybe something in the documentation instead?
