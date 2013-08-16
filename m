From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Re-implement python-wrapper with buildEnv.
Date: Fri, 16 Aug 2013 13:29:46 +0000
Message-ID: <834.c22765914@nixpkgs.nixlore.dev>
In-Reply-To: <834@nixpkgs.nixlore.dev>
References: <834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/834#issuecomment-22765914
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iElectric, I override pythonFull with the `ldap` module added into the search path on my machine, but the ldap module doesn't show up anywhere in my profile. That's what I wanted to fix. Any executabes, libraries, headers, or man pages Python packages might ship won't be visible to the user with the python-wrapper we currently have.

@garbas, I'm not sure what you mean by "impure" in this context. Could you please explain your concern in a little more detail?
