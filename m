From: "studiowena" <studiowena@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: roundcube: Problem with upgrade from 1.4 RC1 to stable 1.4 Updating database schema
Date: Wed, 13 Nov 2019 15:24:54 +0000
Message-ID: <73347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73347
X-GitHub-Login: studiowena
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

Im updating roundcube with shell script
`bin/installto.sh`

everything goes OK but DB update failed with last line

```
Your configuration files are now up-to-date!
Executing database schema update.
Updating database schema (2013011000)... [OK]
Updating database schema (2013042700)... [OK]
Updating database schema (2013052500)... [FAILED]
ERROR: Error in DDL upgrade 2013052500: [1050] Table 'cache_shared' already exists
All done.
```
Dont know if its OK or i need to do something more?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73347
