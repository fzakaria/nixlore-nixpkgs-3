From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages.mermaid-cli: init 8.4.8
Date: Wed, 30 Sep 2020 18:00:46 +0000
Message-ID: <87766.c701550290@nixpkgs.nixlore.dev>
In-Reply-To: <87766@nixpkgs.nixlore.dev>
References: <87766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87766#issuecomment-701550290
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you once again @ysndr. Looks good to me!

![merge](https://user-images.githubusercontent.com/6801001/94722396-41f23e00-0325-11eb-9eb4-670fd344752a.png)


```mermaid
graph TD
    A[Mermaid PR] --> B{{Merge Conflict?}};
    B -->|Yes| C[Resolve];
    C --> B;
    B --> |No| E{{Wait for Merge}};
    E --> |Merged| S[Success!]:::success;
    classDef success fill:#3e3;
    E --> |Too Slow| B;
```
