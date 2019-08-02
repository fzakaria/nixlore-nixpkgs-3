From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [19.03] doc: fix passthru.updateScript help command
Date: Fri, 02 Aug 2019 14:07:01 +0000
Message-ID: <65790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65790
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Currently, the doc looks like this:

![Screenshot from 2019-08-02 15-58-33](https://user-images.githubusercontent.com/91113/62375380-75c5ae00-b53e-11e9-890c-a2418960249a.png)

When i execute that, i get an error:

![Screenshot from 2019-08-02 15-59-55](https://user-images.githubusercontent.com/91113/62375446-9d1c7b00-b53e-11e9-81bb-81df6860324b.png)

But there is a fix in master. So i backported it.

###### Things done

I build the manual as described in the docs.

The results looks completely different than the online doc.

![Screenshot from 2019-08-02 16-01-59](https://user-images.githubusercontent.com/91113/62375630-069c8980-b53f-11e9-90ef-ae7d97e1ead8.png)

I think it **should** be fine, but i see again that contributing to the manual is annoying and inefficient.

It took me 17 minutes to check after making the commit!

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/65790
base-commit: 4f2b76e45fcaf962137ae6a36a9cc60873be6ec2
