From: "kmf" <kmf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabled Virtual Keyboard at login is stuck afterward
Date: Fri, 27 Dec 2024 17:30:31 +0000
Message-ID: <55423.c2563896234@nixpkgs.nixlore.dev>
In-Reply-To: <55423@nixpkgs.nixlore.dev>
References: <55423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55423#issuecomment-2563896234
X-GitHub-Login: kmf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated Code for NixOS 24.11:

```
  services.displayManager.sddm.settings = {
    General = {
      InputMethod="";
    };
  };
```
