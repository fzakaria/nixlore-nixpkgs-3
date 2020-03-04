From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update upstream gotop package
Date: Wed, 04 Mar 2020 16:50:16 +0000
Message-ID: <81560.c594655831@nixpkgs.nixlore.dev>
In-Reply-To: <81560@nixpkgs.nixlore.dev>
References: <81560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81560#issuecomment-594655831
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How do I ensure that only released versions are picked up? v3.3.2 is the version that's been released; v3.4.5 is in soak test. It should be fine, but it's a beta. Is this an issue, and if so, what can I do to make the right thing happen?

Adding a comment in the package file about how to determine the correct release version would help with this. (As would adopting a less confusing versioning policy 😉)
